import 'package:lapaz/data/model/base_service_model/enum_base.dart';
import 'package:lapaz/data/model/order/dish.res.dart';
import 'package:lapaz/data/repositories/order_repo.dart';

class OrderUsecase {
  final OrderReposisotry _orderRepository;

  OrderUsecase({OrderReposisotry? orderRepository})
      : _orderRepository = orderRepository ?? OrderReposisotry();

  Future<DishEntities> getDishe() async {
    var resRepo = await _orderRepository.getDishe();
    var resFake = DishEntities(
      status: StatusRes.success.text,
      message: 'message',
      categoryLv1: [
        CategoryLv1(
          name: 'category1A',
          categoryLv2: [
            CategoryLv2(
              name: 'category2A',
              dishs: [
                Dish(id: '001', name: 'Dish1', price: 100, image: 'image')
              ],
            ),
            CategoryLv2(
              name: 'category2B',
              dishs: [
                Dish(id: '002', name: 'Dish2', price: 200, image: 'image')
              ],
            ),
            CategoryLv2(
              name: 'category2C',
              dishs: [
                Dish(id: '003', name: 'Dish3', price: 300, image: 'image')
              ],
            )
          ],
        ),
        CategoryLv1(
          name: 'category1B',
          categoryLv2: [
            CategoryLv2(
              name: 'category2D',
              dishs: [
                Dish(id: '004', name: 'Dish4', price: 400, image: 'image')
              ],
            ),
            CategoryLv2(
              name: 'category2E',
              dishs: [
                Dish(id: '005', name: 'Dish5', price: 500, image: 'image')
              ],
            ),
            CategoryLv2(
              name: 'category2F',
              dishs: [
                Dish(id: '006', name: 'Dish6', price: 600, image: 'image')
              ],
            )
          ],
        ),
        CategoryLv1(
          name: 'category1B',
          categoryLv2: [
            CategoryLv2(
              name: 'category2D',
              dishs: [
                Dish(id: '004', name: 'Dish4', price: 400, image: 'image')
              ],
            ),
            CategoryLv2(
              name: 'category2E',
              dishs: [
                Dish(id: '005', name: 'Dish5', price: 500, image: 'image')
              ],
            ),
            CategoryLv2(
              name: 'category2F',
              dishs: [
                Dish(id: '006', name: 'Dish6', price: 600, image: 'image')
              ],
            )
          ],
        ),
        CategoryLv1(
          name: 'category1B',
          categoryLv2: [
            CategoryLv2(
              name: 'category2D',
              dishs: [
                Dish(id: '004', name: 'Dish4', price: 400, image: 'image')
              ],
            ),
            CategoryLv2(
              name: 'category2E',
              dishs: [
                Dish(id: '005', name: 'Dish5', price: 500, image: 'image')
              ],
            ),
            CategoryLv2(
              name: 'category2F',
              dishs: [
                Dish(id: '006', name: 'Dish6', price: 600, image: 'image')
              ],
            )
          ],
        ),
        CategoryLv1(
          name: 'category1B',
          categoryLv2: [
            CategoryLv2(
              name: 'category2D',
              dishs: [
                Dish(id: '004', name: 'Dish4', price: 400, image: 'image')
              ],
            ),
            CategoryLv2(
              name: 'category2E',
              dishs: [
                Dish(id: '005', name: 'Dish5', price: 500, image: 'image')
              ],
            ),
            CategoryLv2(
              name: 'category2F',
              dishs: [
                Dish(id: '006', name: 'Dish6', price: 600, image: 'image')
              ],
            )
          ],
        ),
      ],
    );
    return resFake;
  }
}
